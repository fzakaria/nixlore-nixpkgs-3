From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpasswdserver broken on 19.09
Date: Sat, 09 Nov 2019 14:19:38 +0000
Message-ID: <72150.c552104791@nixpkgs.nixlore.dev>
In-Reply-To: <72150@nixpkgs.nixlore.dev>
References: <72150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72150#issuecomment-552104791
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to wrap `libexec/kf5/kiod5` in `kio`.
