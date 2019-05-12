From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821ce: update for Linux 5.0 and 5.1 compatibility
Date: Sun, 12 May 2019 19:53:30 +0000
Message-ID: <61332.c491624126@nixpkgs.nixlore.dev>
In-Reply-To: <61332@nixpkgs.nixlore.dev>
References: <61332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61332#issuecomment-491624126
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s a great question. My preference would be to switch entirely to a date based version number because what we have is, afaiu, too ad hoc. Realtek made one code drop a year+ ago, and I’m not sure what versioning approach is used by the various entities that have patched their copies of that release since then. 

I’m open to whatever anyone wants to do, however.
