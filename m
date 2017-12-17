From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use GTK3 by default where applicable
Date: Sun, 17 Dec 2017 08:38:13 +0000
Message-ID: <18559.c352240399@nixpkgs.nixlore.dev>
In-Reply-To: <18559@nixpkgs.nixlore.dev>
References: <18559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18559#issuecomment-352240399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS can do per-name output white-listing already, so that could be re-used easily: `environment.extraOutputsToInstall` (affecting additions via `systemPackages`).
