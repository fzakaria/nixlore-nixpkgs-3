From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Fri, 09 Feb 2018 03:42:39 +0000
Message-ID: <34726.c364326609@nixpkgs.nixlore.dev>
In-Reply-To: <34726@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#issuecomment-364326609
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xf86 input libinput is now required by plasma-desktop. Otherwise the "mouse" system settings is not present:

* https://github.com/coreyoconnor/nixpkgs/commit/d8689865bf8af6159333cba1e2f953f3eec27720
