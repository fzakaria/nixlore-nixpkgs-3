From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ACME certificates in Nginx: "At the moment you still have to restart Nginx after the ACME certs arrive."
Date: Mon, 11 Dec 2017 09:43:19 +0000
Message-ID: <30945.c350672172@nixpkgs.nixlore.dev>
In-Reply-To: <30945@nixpkgs.nixlore.dev>
References: <30945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30945#issuecomment-350672172
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: I just had had a case where the LE certificate was renewed but the change was not picked up by nginx (until I manually restarted nginx) (few weeks old 17.09). Seems like this is still necessary.
