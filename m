From: "sylvestre" <sylvestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: enable official branding
Date: Sat, 14 Apr 2018 17:54:38 +0000
Message-ID: <36449.c381347552@nixpkgs.nixlore.dev>
In-Reply-To: <36449@nixpkgs.nixlore.dev>
References: <36449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36449#issuecomment-381347552
X-GitHub-Login: sylvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please keep disable-alsa.
In general, please do like Firefox on Debian is doing (including using nss).

I know distro like to use system libraries (I am a debian developer myself) but we (Mozilla) prefer to have the exact library... especially with security libs like nss.
