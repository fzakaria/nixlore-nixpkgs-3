From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Fri, 24 Apr 2015 08:34:00 +0000
Message-ID: <7357.c95852567@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-95852567
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yes, as long as I fix build issues and test it :D After the merge this PR would trigger another big rebuild, I wouldn't fix webkit now. There are several tricky problems out there. First of all I don't like gnutls propagating those build inputs, and also `-ltspi` from trousers is not found in gnome-documents for some other weird reasons. Hence after fixing those, it will be yet another rebuild...

Because this PR has been tested on nixos unstable, not on staging.
