From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Thu, 28 Jan 2016 21:15:33 +0000
Message-ID: <12655.c176422131@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-176422131
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome stuff! Assuming that one reloads the webserver in `acme.postRun` anyway, creating a self-signed cert via the module would be a ok-ish solution, right? I can't really think of anything better.
