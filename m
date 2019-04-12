From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: add sudo to buildInputs
Date: Fri, 12 Apr 2019 23:22:12 +0000
Message-ID: <59361.c482751279@nixpkgs.nixlore.dev>
In-Reply-To: <59361@nixpkgs.nixlore.dev>
References: <59361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59361#issuecomment-482751279
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Wrapping sudo would not work anyway since it needs `setuid` to work.
