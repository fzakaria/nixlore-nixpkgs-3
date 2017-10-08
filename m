From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 13:51:22 +0000
Message-ID: <30219.c335007975@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335007975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to read https://gnunet.org/gnurl for the answer to that question.

The point in this issue is that you seem to leave out what makes gnURL gnURL, a set of pre-defined configurations and a limited subset of cURL (basically just HTTP+HTTPS build against GnuTLS as SSL backend).
Since I brought gnURL to the point where it can be installed along with cURL on the same system, there is no reason to add more to it than we intended to add to it. Note that I didn't initiate gnURL, so if you have questions beyond this page, you can build the recent GNUnet handbook or file a bug at our upstream bugtracker to make the reasons behind gnURL more clear ( - which would be welcome, since we started working on a new website)
