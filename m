From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Tue, 09 Jun 2020 05:46:24 +0000
Message-ID: <87258.c641043257@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-641043257
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I fixed path to ifconfig. vscode tries to get id of machine and it uses mac address (hashed) to do so, see here: https://github.com/microsoft/vscode/blob/c6c6969c3c1d5a975ed213d58a586ec1f1007c33/src/vs/base/node/id.ts#L95

Path is fixed now, so this will work.
