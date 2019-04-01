From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: make reproducible by not relying on mcopy's readdir
Date: Mon, 01 Apr 2019 16:21:54 +0000
Message-ID: <57559.c478647530@nixpkgs.nixlore.dev>
In-Reply-To: <57559@nixpkgs.nixlore.dev>
References: <57559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57559#issuecomment-478647530
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this did break master as reported in #58691. I've reverted for now and re-opened as WIP in https://github.com/NixOS/nixpkgs/pull/58694
