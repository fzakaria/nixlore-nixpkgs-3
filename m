From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Pass required --report-stats opt
Date: Mon, 17 Oct 2016 10:54:15 +0000
Message-ID: <19591.c254175890@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591#issuecomment-254175890
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code snippet seems pretty convincing: https://github.com/matrix-org/synapse/blob/9bba6ebaa903a81cd94fada114aa71e20b685adb/synapse/config/_base.py#L238-L242 is why I merged it, @Ralith. Think I should back it out?
