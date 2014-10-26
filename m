From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hsc3 haskell package.
Date: Sun, 26 Oct 2014 13:15:01 +0000
Message-ID: <4672.c60517045@nixpkgs.nixlore.dev>
In-Reply-To: <4672@nixpkgs.nixlore.dev>
References: <4672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4672#issuecomment-60517045
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that upstream's cabal field only says GPL: we don't have a field for this in our licenses. Also I don't see a LICENSE file in the project source and the README just links to http://www.gnu.org/copyleft/ .

What should happen here is that this should be merged and upstream should be asked to properly specify the License field and to add a LICENSE file.
