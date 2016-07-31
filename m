From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mariadb rework (WIP)
Date: Sun, 31 Jul 2016 20:11:26 +0000
Message-ID: <17413.c236453749@nixpkgs.nixlore.dev>
In-Reply-To: <17413@nixpkgs.nixlore.dev>
References: <17413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17413#issuecomment-236453749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### TODO:
- [x] check other libmysqlclient users for problems similar to Qt, as headers for it are on a separate prefix now.
- [ ] find a less radical solution for (possible) 16.03 vulnerability.
