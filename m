From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3d permission error
Date: Mon, 02 Jan 2017 12:41:35 +0000
Message-ID: <21579.c269967595@nixpkgs.nixlore.dev>
In-Reply-To: <21579@nixpkgs.nixlore.dev>
References: <21579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21579#issuecomment-269967595
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to install Chromium SUID binary (`security.chromiumSuidSandbox.enable = true;`).
