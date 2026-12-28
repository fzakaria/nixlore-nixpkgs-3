From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: fix build compatibility with OCCT 8
Date: Mon, 28 Dec 2026 23:16:30 +0000
Message-ID: <607326.c8167501859@nixpkgs.nixlore.dev>
In-Reply-To: <607326@nixpkgs.nixlore.dev>
References: <607326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607326#issuecomment-8167501859
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, i'd argue just do the update, globally, for everything (we should just have a single `vtk` attribute). Anything that breaks gets fixed if it has patches and stays broken if not. It is unsustainable to package every version of everything.
