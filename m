From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added tldr package
Date: Sun, 03 Jan 2016 21:45:18 +0000
Message-ID: <12117.c168542973@nixpkgs.nixlore.dev>
In-Reply-To: <12117@nixpkgs.nixlore.dev>
References: <12117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12117#issuecomment-168542973
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it, there are a few other things that need fixing:
- Please use (double space) indentation and newlines:

```
{
  hiWerld = ''
    echo Hello world.
  '';

  IAm = "hungry";
}
```
- It's customary to put `src` right under `name` for easy updating, and because it makes chronological sence.
- No need for ; at the end of lines in bash code.
- No need to close pull requests for changes, just `git push -f` to the PR branch instead.
- Some `meta` goodness would be nice. At least a license & description.
