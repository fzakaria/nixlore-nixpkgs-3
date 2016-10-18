From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Tue, 18 Oct 2016 10:35:27 +0000
Message-ID: <19626.c254470030@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#issuecomment-254470030
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues merging this:
- it compares to staging evaluation that was mostly canceled, so there might be more failures
- we still have to run all nixos tests before it's merged to staging. It's important to not break everything as that will block others from using staging
