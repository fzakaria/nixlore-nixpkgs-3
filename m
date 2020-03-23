From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove manual service
Date: Mon, 23 Mar 2020 13:37:58 +0000
Message-ID: <83199.r379435035@nixpkgs.nixlore.dev>
In-Reply-To: <83199@nixpkgs.nixlore.dev>
References: <83199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83199#pullrequestreview-379435035
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I like this approach and IMO we don't loose any functionality (regarding the default configuration) while removing unnecessary complexity.

Adding a nice error message for the removed modules would improve the user experience, but I consider it optional as there should be very few users (but in any case it would probably be nice to have).

Reviewed-by: primeos <primeos@users.noreply.github.com>
