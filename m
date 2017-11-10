From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: fix failing tests on darwin
Date: Fri, 10 Nov 2017 20:24:16 +0000
Message-ID: <31487.r75871866@nixpkgs.nixlore.dev>
In-Reply-To: <31487@nixpkgs.nixlore.dev>
References: <31487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31487#pullrequestreview-75871866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-darwin

```

nbconvert/filters/tests/test_datatypefilter.py::TestDataTypeFilter::test_null
  /private/tmp/nix-build-python2.7-nbconvert-5.3.1.drv-0/nbconvert-5.3.1/nbconvert/filters/datatypefilter.py:41: UserWarning: Your element with mimetype(s) [] is not able to be represented.
    mimetypes=output.keys())

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============= 206 passed, 29 skipped, 3 warnings in 112.50 seconds =============
copying 1 paths...
copying path '/nix/store/x9rsqs9xc9p8j12d6bfca8z0wls63yij-python2.7-nbconvert-5.3.1'...
/nix/store/x9rsqs9xc9p8j12d6bfca8z0wls63yij-python2.7-nbconvert-5.3.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
