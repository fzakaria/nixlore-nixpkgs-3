From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 07 Jun 2020 10:26:15 +0000
Message-ID: <87258.c640193164@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-640193164
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did following changes:

- Update to latest 3.4.1 version
- Explicitly set `nodejs` version to 12 and `python` version to 3
- Use `stdenv.lib.fakeSha256`

Missing changes (planning to implement):

- Disable notifications for automatic updates.

Please review, it can be merged without disabled automatic updates.
