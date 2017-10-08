From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 19:07:47 +0000
Message-ID: <30219.c335030362@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335030362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it is a general purpose library like libcurl. Any other project can use it. So it is no "should not", I'm just not aware of any other software relying on it *at this point*.

What extra complexcity? In the end it is up to you how you resolve this. It is just our *recommendation* in GNUnet to use libgnurl instead of libcurl *or* a curl build exactly like this. Please consult the GNUnet documentation to read more about this (https://gnunet.org/git/gnunet.git/tree/doc or the drupal one with less structure at https://gnunet.org), and https://gnunet.org/git/gnunet.git/tree/configure.ac#n480. In Guix we keep it as a public variable available like curl.
