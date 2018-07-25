From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest neomutt is unable to send email
Date: Wed, 25 Jul 2018 08:43:34 +0000
Message-ID: <44018.c407680402@nixpkgs.nixlore.dev>
In-Reply-To: <44018@nixpkgs.nixlore.dev>
References: <44018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44018#issuecomment-407680402
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if your script is in PATH and you call it by its name instead of an absolute path? If so this could be caused by neomutt/neomutt@4c95290dc425770cf95f1dd72730a81e47f29a51. However the man page still has absolute paths in the examples, so I'm not sure.
