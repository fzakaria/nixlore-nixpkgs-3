From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gedit: 3.22.1 -> 3.28.0
Date: Sun, 18 Mar 2018 17:39:13 +0000
Message-ID: <37303.c374021153@nixpkgs.nixlore.dev>
In-Reply-To: <37303@nixpkgs.nixlore.dev>
References: <37303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37303#issuecomment-374021153
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this package / all GNOME packages could set `meta.branch = "3.22";` (or an auto-calculated variant) and have the scripts avoid updating past that.
