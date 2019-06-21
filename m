From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bluetooth: don't install obex tools by default
Date: Fri, 21 Jun 2019 11:34:17 +0000
Message-ID: <63607.c504394014@nixpkgs.nixlore.dev>
In-Reply-To: <63607@nixpkgs.nixlore.dev>
References: <63607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63607#issuecomment-504394014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only problem I see here could be like applications relying on `obexftp` being in the global environment and removing them would break them. (IIRC some plasma related utilities).
