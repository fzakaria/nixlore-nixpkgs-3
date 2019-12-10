From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Tue, 10 Dec 2019 11:43:55 +0000
Message-ID: <74126.c563996346@nixpkgs.nixlore.dev>
In-Reply-To: <74126@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#issuecomment-563996346
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix the format issues by copying the python code to a dedicated file and use black to format it before copying it back into the file.
