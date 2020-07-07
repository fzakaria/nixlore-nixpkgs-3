From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Tue, 07 Jul 2020 01:07:01 +0000
Message-ID: <84150.c654539686@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#issuecomment-654539686
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing/removing some of the fixup commits, particularly:
```
mirage: feedback
mirage: also remove propagatedBuildInputs
Revert "mirage: also remove propagatedBuildInputs" 
```
