From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Wed, 19 Mar 2025 16:20:22 +0000
Message-ID: <67576.c2737275062@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2737275062
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, if this was already discussed somewhere and I just missed it.

Since GIMP 3.0 is not backward compatible with GIMP 2.10 and earlier versions (in terms of plugins and user scripts and API), could it be desirable to release GIMP 3.0 as `gimp`, but keep GIMP 2.10 available as `gimp_2` or something at least for a short while?

I understand that nixpkgs generally discourages keeping multiple versions of the same software, but the contributing guidelines say that multiple versions can be packaged if "there is a good reason to do so". And the given examples seem applicable to this case.
