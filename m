From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara player: init at 0.9.3
Date: Wed, 16 Nov 2016 10:13:54 +0000
Message-ID: <19509.c260907048@nixpkgs.nixlore.dev>
In-Reply-To: <19509@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509#issuecomment-260907048
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. also tried this and didn't get any playback working, devices selection empty as well.

I also noticed lots of sqlite errors like this:

```
Error: SQL ERROR: Store setting: Cannot insert setting remote_control_port
Error: attempt to write a readonly database Unable to fetch row
Error: INSERT INTO settings VALUES(:key, :val);

```
