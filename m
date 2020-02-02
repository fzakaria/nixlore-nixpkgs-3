From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 02 Feb 2020 21:07:56 +0000
Message-ID: <79068.c581177416@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581177416
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember that you’ll probably want to make sure that that can be merged into upstream, as otherwise this package will have to be marked as modified.

From the license:

> Altered source/binary versions must be plainly marked as such, and must not be misrepresented as being the original software.

**Edit:** What I mean is that it is important that the syntax is compatible with the old invocation syntax, as otherwise it probably won’t be merged into VVVVVV itself.
