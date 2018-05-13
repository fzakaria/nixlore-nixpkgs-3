From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Sun, 13 May 2018 18:40:32 +0000
Message-ID: <40427.c388647120@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-388647120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I think it would be nice to get rid of patching executables, I do think it is the preferred solution. Maybe we should look into using whatever 2to3 uses to parse and modify.
