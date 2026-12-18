From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Fri, 18 Dec 2026 20:21:55 +0000
Message-ID: <368449.c7852309012@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-7852309012
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218202155.IF42O_zzr2lKqs7M-wdtJhkiD58KqAJtf4_JNE5IBdY@z>

@merrkry IMHO the details (owner/group/mode/qgroup) of the `.snapshot` directory should be configurable or, at the very least, there should be a way to disable adding the tmpfiles rule if one wants to DIY.
