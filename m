From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Convert maintainer file entries to attributes, add github handles
Date: Sat, 03 Mar 2018 20:01:59 +0000
Message-ID: <36119.c370175598@nixpkgs.nixlore.dev>
In-Reply-To: <36119@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119#issuecomment-370175598
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @aszlig’s input, I added a `shortName` property, which is used by hydra to send mails. @FRidh this should supersede #34842, minus the need for parsing.
