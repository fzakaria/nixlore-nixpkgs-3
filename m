From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus does not recognize image mimetypes
Date: Tue, 12 Jan 2016 09:02:32 +0000
Message-ID: <12280.c170844576@nixpkgs.nixlore.dev>
In-Reply-To: <12280@nixpkgs.nixlore.dev>
References: <12280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12280#issuecomment-170844576
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird nautilus depends on shared_mime_info, I guess at runtime it forgets the buildtime path then. Will look into it.
