From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Sun, 04 Oct 2015 14:32:49 +0000
Message-ID: <10158.c145354357@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-145354357
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if user sets `services.transmission.settings = { foo = ...; }` then `services.transmission.settings.download-dir` will not exist. (To check if download-dir exists, try `cfg.settings ? download-dir`.)
