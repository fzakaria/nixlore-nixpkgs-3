From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Nixpkgs manual structure: visibility of package usage notes
Date: Tue, 14 Jan 2020 15:35:12 +0000
Message-ID: <77555.c574232588@nixpkgs.nixlore.dev>
In-Reply-To: <77555@nixpkgs.nixlore.dev>
References: <77555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77555#issuecomment-574232588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The part Builders describes builder functions as well as packages obtained using some of those functions. I suppose the chapter Packages could become a part Packages.

I merged all of it together with as reason basically a comment you made:
> On the other hand, I think the package notes are a mess right now, as there is no separation between notes of type «this is how you update X.org» and «this is how you use Steam»
