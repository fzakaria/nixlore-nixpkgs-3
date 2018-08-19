From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testdisk-photorec: init at 7.0
Date: Sun, 19 Aug 2018 13:59:45 +0000
Message-ID: <45329.c414129741@nixpkgs.nixlore.dev>
In-Reply-To: <45329@nixpkgs.nixlore.dev>
References: <45329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45329#issuecomment-414129741
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I think ofborg has a bug... I told it to build before the eval was complete and it built two times (though the second was a no-op). One before and one after the eval. Or maybe someone else told it to build too and deleted their comment afterwards.

edit: the arm one was a noop, but the x86 one wasn't... wat.
editedit: oh I get it, the x86 one got built on two different machines/clusters
editeditedit: reported: https://github.com/NixOS/ofborg/issues/227
