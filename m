From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll: linking to wrong version of python
Date: Fri, 08 Jan 2016 02:28:01 +0000
Message-ID: <12224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12224
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running jekyll in this fashion

```
#jekyll new test

#cd test

#jekyll serve

Configuration file: /home/mog/docs/code/test/_config.yml

            Source: /home/mog/docs/code/test

       Destination: /home/mog/docs/code/test_site

      Generating... 

  Liquid Exception: Failed to get header. in _posts/2016-01-07-welcome-to-jekyll.markdown
```

when searching the error online it seems to be that its an incompatible version of python https://teamtreehouse.com/community/error-running-jekyll-serve-liquid-exception-failed-to-get-header
it seems that they only support python2.7.  I looked at the nix and didnt see how it was pulling in python.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12224
