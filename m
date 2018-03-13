From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rake out of date
Date: Tue, 13 Mar 2018 16:25:52 +0000
Message-ID: <36912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36912
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Latest version: 12.3.0 - October 25, 2017 (83 KB)

```
{
  rake = {
    source = {
      remotes = ["https://rubygems.org"];
      sha256 = "01j8fc9bqjnrsxbppncai05h43315vmz9fwg28qdsgcjw9ck1d7n";
      type = "gem";
    };
    version = "12.0.0";
  };
}
```

### Steps to reproduce
look in master

Where does that sha256 hash come from btw?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36912
