From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Mon, 25 Feb 2019 12:57:38 +0000
Message-ID: <55994.c467001454@nixpkgs.nixlore.dev>
In-Reply-To: <55994@nixpkgs.nixlore.dev>
References: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994#issuecomment-467001454
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually pretty bad.  KDE stops working right in the middle of a session, when an automatic system update has finished, and the logged-in user has an application installed in her user environment, which still references old qt library versions.
