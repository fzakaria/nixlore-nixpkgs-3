From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Wed, 19 Mar 2025 16:37:48 +0000
Message-ID: <67576.c2737329987@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2737329987
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, if this was already discussed somewhere and I just missed it.
> 
> Since GIMP 3.0 is not backward compatible with GIMP 2.10 and earlier versions (in terms of plugins and user scripts and API), could it be desirable to release GIMP 3.0 as `gimp`, but keep GIMP 2.10 available as `gimp_2` or something at least for a short while?

Just to add extra info deprecate it at `25.11` that leaves you two versions to move over. you can do this by first adding a todo then warning in `25.05` then you know what to do at `25.11`.

Even tho I have been told to stop making comments, but this was not clarified. I will be no longer making comments until it's in common-sense as a developer and against policies/guidelines.
