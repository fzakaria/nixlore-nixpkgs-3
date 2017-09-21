From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Thu, 21 Sep 2017 11:25:40 +0000
Message-ID: <27394.c331128728@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-331128728
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the approach I've taken here of making docs in code makes the lib functions much too hard to read, and the output too hard to make right. With this proof of concept, I'm throwing it away and am going to explore just writing docbook.
