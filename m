From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Thu, 13 Feb 2014 09:11:29 +0000
Message-ID: <1455.c34960144@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-34960144
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why cp instead of mv? If it's not moved, won't glib-2.0/schemas/gschemas.compiled keep conflicting?
