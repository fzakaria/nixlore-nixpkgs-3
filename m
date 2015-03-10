From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update moderncv SHA
Date: Tue, 10 Mar 2015 19:59:49 +0000
Message-ID: <6747.c78135303@nixpkgs.nixlore.dev>
In-Reply-To: <6747@nixpkgs.nixlore.dev>
References: <6747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6747#issuecomment-78135303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should use `fetchzip` instead to avoid further hash changes in future. Anyone else has experience with launchpad-generated zips?
