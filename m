From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olm: Allow building on Darwin
Date: Mon, 01 Jul 2019 16:50:12 +0000
Message-ID: <63958.c507343201@nixpkgs.nixlore.dev>
In-Reply-To: <63958@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958#issuecomment-507343201
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdarnell I'm sorry for the confusion. Breaking down the commit into 3 different commits (one per derivation) was correct, just the wording was not. I was expecting to see something along these lines:

- olm: allow building on Darwin
- weechat-matrix-bridge: mark package as broken on Darwin
- mtxclient: mark package as broken on Darwin

Thanks!
