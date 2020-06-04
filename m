From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oracle-instantclient does not export required env variables
Date: Thu, 04 Jun 2020 12:23:30 +0000
Message-ID: <20354.c638814205@nixpkgs.nixlore.dev>
In-Reply-To: <20354@nixpkgs.nixlore.dev>
References: <20354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20354#issuecomment-638814205
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written in 2018, this is a nodejs issue, and could probably be fixed by passing in the right `odpi` library to the nodejs build process. As you're not using any nixpkgs packages here, closing.
