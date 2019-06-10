From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Mon, 10 Jun 2019 21:01:27 +0000
Message-ID: <62933.c500593161@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500593161
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case let's measure closure size difference; worst case it'll be simple enough to move it to a separate output.

On June 10, 2019 11:59:05 PM GMT+03:00, Matthew Bauer <notifications@github.com> wrote:
>Looks good! d21b6702a3fae4c0c5003b08741f1a1d4d6c815a actually predates
>multiple outputs, so I suspect it is not a problem anymore?
>
>--
>You are receiving this because you commented.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500592304

--
Nikolay.
