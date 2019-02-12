From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraGroups list does not create groups
Date: Tue, 12 Feb 2019 06:23:15 +0000
Message-ID: <55557.c462632242@nixpkgs.nixlore.dev>
In-Reply-To: <55557@nixpkgs.nixlore.dev>
References: <55557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55557#issuecomment-462632242
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not supposed to create groups, just specify group membership. It should probably give an error message if you're referencing a non-existent group, though.

I agree, a non-existent reference should throw an error. NixOS's current implementation may not be programmed to create the groups, but it *should* create the groups, as this is consistent with the declarative configuration philosophy that NixOS is built around.
