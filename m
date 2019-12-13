From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 14:28:17 +0000
Message-ID: <75054.c565460349@nixpkgs.nixlore.dev>
In-Reply-To: <75054@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#issuecomment-565460349
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar made all as you said. The problem is still there. Seems that we are missing something. The most interesting thin that in https://github.com/NixOS/nixpkgs/pull/75054/commits/d409fe39cee63f84846c75c3a5761fb5e446fa30 all worked, I guess that the problem is - that using `buildPythonApplication` for some bugs or wrong configuration same actions like in https://github.com/NixOS/nixpkgs/pull/75054/commits/d409fe39cee63f84846c75c3a5761fb5e446fa3 are not reproduced.
