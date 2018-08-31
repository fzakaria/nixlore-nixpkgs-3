From: "SebMdB" <SebMdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 13:44:49 +0000
Message-ID: <45730.c417668716@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#issuecomment-417668716
X-GitHub-Login: SebMdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added "disabledIf (!isPy3k)" because Snakemake is no longer supported on Python 2.
