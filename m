From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroku toolbelt is broken (in an unrecoverable manner) after deleting your ~/.heroku directory
Date: Wed, 06 Apr 2016 15:31:18 +0000
Message-ID: <14496.c206430938@nixpkgs.nixlore.dev>
In-Reply-To: <14496@nixpkgs.nixlore.dev>
References: <14496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14496#issuecomment-206430938
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone want to try preserve `HEROKU_NODE_PATH` for heroku command here https://github.com/heroku/heroku/blob/master/lib/heroku/jsplugin.rb#L171 ?

I'm not Ruby dev but it looks like possible solution http://stackoverflow.com/a/9357883
