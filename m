From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: 1.7.6 -> 1.8.0
Date: Wed, 30 Dec 2026 11:53:07 +0000
Message-ID: <609392.c8219985301@nixpkgs.nixlore.dev>
In-Reply-To: <609392@nixpkgs.nixlore.dev>
References: <609392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609392#issuecomment-8219985301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609392`
Commit: `49bbccc04cfc879dd73907bbbd19b973a7cec4b9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- inventree

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- inventree

---

inventree
<pre>    import common.serializers
  File &quot;/nix/store/zl44lnzij8flpix30wsr3qr19wwjxs91-inventree-1.8.0/lib/inventree/src/backend/InvenTree/common/serializers.py&quot;, line 35, in &lt;module&gt;
    from InvenTree.mixins import DataImportExportSerializerMixin
  File &quot;/nix/store/zl44lnzij8flpix30wsr3qr19wwjxs91-inventree-1.8.0/lib/inventree/src/backend/InvenTree/InvenTree/mixins.py&quot;, line 9, in &lt;module&gt;
    from rest_framework import generics, mixins, status
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/generics.py&quot;, line 9, in &lt;module&gt;
    from rest_framework import mixins, views
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py&quot;, line 18, in &lt;module&gt;
    from rest_framework.schemas import DefaultSchema
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/schemas/__init__.py&quot;, line 32, in &lt;module&gt;
    authentication_classes=api_settings.DEFAULT_AUTHENTICATION_CLASSES,
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 231, in __getattr__
    val = perform_import(val, attr)
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 174, in perform_import
    return [import_from_string(item, setting_name) for item in val]
            ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 186, in import_from_string
    raise ImportError(msg)
ImportError: Could not import &#x27;users.authentication.ApiTokenAuthentication&#x27; for API setting &#x27;DEFAULT_AUTHENTICATION_CLASSES&#x27;. ImportError: cannot import name &#x27;APIView&#x27; from partially initialized module &#x27;rest_framework.views&#x27; (most likely due to a circular import) (/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py).</pre>

---

inventree
<pre>    import common.serializers
  File &quot;/nix/store/qj09d8l1p257drl6v2chkc9sqx53bd46-inventree-1.8.0/lib/inventree/src/backend/InvenTree/common/serializers.py&quot;, line 35, in &lt;module&gt;
    from InvenTree.mixins import DataImportExportSerializerMixin
  File &quot;/nix/store/qj09d8l1p257drl6v2chkc9sqx53bd46-inventree-1.8.0/lib/inventree/src/backend/InvenTree/InvenTree/mixins.py&quot;, line 9, in &lt;module&gt;
    from rest_framework import generics, mixins, status
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/generics.py&quot;, line 9, in &lt;module&gt;
    from rest_framework import mixins, views
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py&quot;, line 18, in &lt;module&gt;
    from rest_framework.schemas import DefaultSchema
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/schemas/__init__.py&quot;, line 32, in &lt;module&gt;
    authentication_classes=api_settings.DEFAULT_AUTHENTICATION_CLASSES,
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 231, in __getattr__
    val = perform_import(val, attr)
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 174, in perform_import
    return [import_from_string(item, setting_name) for item in val]
            ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 186, in import_from_string
    raise ImportError(msg)
ImportError: Could not import &#x27;users.authentication.ApiTokenAuthentication&#x27; for API setting &#x27;DEFAULT_AUTHENTICATION_CLASSES&#x27;. ImportError: cannot import name &#x27;APIView&#x27; from partially initialized module &#x27;rest_framework.views&#x27; (most likely due to a circular import) (/nix/store/8ixjprffz2ryhmz2ssrig65ifywsi772-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py).</pre>
