From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Thu, 30 Jan 2020 19:06:57 +0000
Message-ID: <78792.c580406129@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-580406129
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea would be to make the command just collect things into an array and then at the end execute all the changes in one hook?
