From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdoc: 0.94.2 -> 0.95
Date: Wed, 01 Mar 2017 17:45:17 +0000
Message-ID: <23313.c283414234@nixpkgs.nixlore.dev>
In-Reply-To: <23313@nixpkgs.nixlore.dev>
References: <23313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23313#issuecomment-283414234
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless something changed quite recently, meta.platforms is needed for the package to be built by the build farm. (Please correct me if I'm wrong.)
