From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FMOD libraries source unavailable
Date: Tue, 01 Mar 2016 16:17:55 +0000
Message-ID: <10213.c190790448@nixpkgs.nixlore.dev>
In-Reply-To: <10213@nixpkgs.nixlore.dev>
References: <10213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10213#issuecomment-190790448
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for the OSX binaries. Dwarf Fortress actually distributes fmod for Mac OS X.

Here's the relevant license section:

> ## REDISTRIBUTION LICENSE (FMOD EX AND FMOD STUDIO)
> 
> IF THE USER WISHES TO REDISTRIBUTE FMOD AS PART OF AN ENGINE OR TOOL SOLUTION,
> THE USER MUST APPLY TO FIRELIGHT TECHNOLOGIES TO BE GRANTED A 'REDISTRIBUTION
> LICENSE'.  
> TO APPLY FOR THIS LICENSE WRITE TO SALES@FMOD.COM WITH THE RELEVANT DETAILS.

So they must be expecting static compilation.
