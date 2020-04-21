From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.binutils: propagate man pages from darwin.cctools
Date: Tue, 21 Apr 2020 13:58:45 +0000
Message-ID: <85653.c617197847@nixpkgs.nixlore.dev>
In-Reply-To: <85653@nixpkgs.nixlore.dev>
References: <85653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85653#issuecomment-617197847
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 
That was to do with the common binutils wrapper and in the end symlinks were used. The main purpose of this change is to get the right man pages. The man pages from Apple are better describing bintools from Apple than man pages from the GNU project.
