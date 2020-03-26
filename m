From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: switch download from FTP to HTTPS
Date: Thu, 26 Mar 2020 13:53:12 +0000
Message-ID: <83407.c604443556@nixpkgs.nixlore.dev>
In-Reply-To: <83407@nixpkgs.nixlore.dev>
References: <83407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83407#issuecomment-604443556
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, under normal circumstances I'd send it straight to master, but since this is not an urgent change and since there are sudo changes on the `staging` branch that'd cause git merge conflicts when you eventually hit master, I sent it to staging to save you and @FRidh some effort.  :)
