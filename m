From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree licenses are not marked as unfree
Date: Wed, 27 Jun 2018 07:16:52 +0000
Message-ID: <20256.c400568194@nixpkgs.nixlore.dev>
In-Reply-To: <20256@nixpkgs.nixlore.dev>
References: <20256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20256#issuecomment-400568194
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 Thanks for the fixes

@oxij I think to make this clearly actionable something to agree with or disagree with about specifying unfree and redistributable has to be written explicitly. Maybe even as a separate issue.

As for defaults for `free=`, I think that changing the default would create a bit of a gotcha. Maybe just making that field obligatory could be a good idea, though…

(I think everything OSI-approved will end up marked as fully free in any case)
