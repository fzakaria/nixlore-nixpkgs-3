From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraGroups list does not create groups
Date: Mon, 11 Feb 2019 11:11:53 +0000
Message-ID: <55557.c462291697@nixpkgs.nixlore.dev>
In-Reply-To: <55557@nixpkgs.nixlore.dev>
References: <55557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55557#issuecomment-462291697
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not supposed to create groups, just specify group membership. It should probably give an error message if you're referencing a non-existent group, though.
