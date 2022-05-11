From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Wed, 11 May 2022 01:26:26 +0000
Message-ID: <26722.c1123080019@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1123080019
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am seeing these lines in the journal that mention Plymouth:
> ```
> May 10 19:03:41 ken systemd[1]: Forward Password Requests to Plymouth was skipped because of a failed condition check (ConditionPathExists=/run/plymouth/pid).
> May 10 19:03:42 ken systemd[1]: Starting Tell Plymouth To Write Out Runtime Data...
> May 10 19:03:42 ken systemd[1]: Finished Tell Plymouth To Write Out Runtime Data.
> ```
> 
> The "condition check" message is repeated half a dozen times.

@dasJ does this have implications wrt #170136 ?
