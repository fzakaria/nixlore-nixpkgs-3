From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LightDM: Set default user session when possible.
Date: Sun, 04 Mar 2018 19:37:44 +0000
Message-ID: <36300.c370257068@nixpkgs.nixlore.dev>
In-Reply-To: <36300@nixpkgs.nixlore.dev>
References: <36300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36300#issuecomment-370257068
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz This is purely useful for the session it defaults to on first ever login. I was very surprised to find myself in the wrong session despite having `default`s set, and it took me a bit to realize what I needed to do. Now, whenever you configure a new system, it will default to the right session out of the gate.
