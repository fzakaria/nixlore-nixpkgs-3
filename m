From: "digitalsignalperson" <digitalsignalperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creation date not shown in Dolphin file manager
Date: Tue, 28 Jan 2020 02:13:39 +0000
Message-ID: <68334.c579046951@nixpkgs.nixlore.dev>
In-Reply-To: <68334@nixpkgs.nixlore.dev>
References: <68334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68334#issuecomment-579046951
X-GitHub-Login: digitalsignalperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When glibc gets bumped, will kdeFrameworks need to be rebuilt?

Looks like the statx detection is done at compile time https://phabricator.kde.org/D20096
