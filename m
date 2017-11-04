From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Sat, 04 Nov 2017 15:01:02 +0000
Message-ID: <30371.c341903381@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-341903381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Hmm. I diffed the file trees again and the `libgepub` is the only one that stands out. Since it is not possible to update `gnome-documents` without also updating the GNOME platform and it is the only derivation depending on `Gepub`, I left the commit for #29392.
