From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Thu, 21 Mar 2019 15:49:56 +0000
Message-ID: <57837.c475286875@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-475286875
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that was my bad. I rebuilt with `proprietaryCodecs = true`, now the videos play again, but `chrome://media-internals` still shows a software renderer ... unsure how to proceed here.

Updated build is at `https://bendlas.net/public/chromium-vaapi-prc.nar.xz`
