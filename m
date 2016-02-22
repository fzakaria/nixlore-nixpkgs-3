From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 22 Feb 2016 04:04:55 +0000
Message-ID: <10851.c186994934@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-186994934
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The improved fixpoint is #9400, I have rebased and updated it so it should be ready to merge. After that, I would look at reopening #10307, it is the kind of change that bitrots very quickly. And only after those two have been merged would I look at this again; currently people are using `replaceRuntimeDependencies` which seems to be working OK (not great, as @nbp's presentation points out).
